<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\Company;
use Validator;

class CompanyController extends Controller
{
    public function index(Request $request)
    {
        
        $page_heading = "Company";
        $companies  = [];
        return view('admin.company.index', compact('page_heading'));
    }
    public function getData_old(Request $request)
    {

        
        $columns = [
            0 => 'id',
            1 => 'company_name',
            2 => 'email',
            3 => 'mobile',
            4=>'created_at',
            5=>'active'
            
        ];
        $data = Company::where('deleted',0)->withCount('contests');


        $totalData = $data->count();

        $totalFiltered = $totalData;

        $limit = $request->input('length');
        $start = $request->input('start');
        $order = $columns[$request->input('order.0.column')];
        $dir   = $request->input('order.0.dir');

        if (empty($request->input('search.value'))) {
            $record = $data
                ->offset($start)
                ->limit($limit)
                ->orderBy($order, $dir)
                ->get();  //  print_r($record);
        } else {
            $search = $request->input('search.value');
            //$data->where('name', 'ILIKE', "%{$search}%");
            $data->where(function($query) use ($search) {
                $query->where('company_name', 'ILIKE', "%{$search}%")
                    ->orWhere('email', 'ILIKE', "%{$search}%")
                    ->orWhere('mobile', 'ILIKE', "%{$search}%");
            });
            $record = $data->offset($start)
                ->limit($limit)
                ->orderBy($order, $dir)
                ->get();
            $totalFiltered = $data->count();
        }

        $data = [];
        if (!empty($record)) {

            foreach ($record as $key => $row) {

                
                $counter = ($request->input('start')) ? ($request->input('start') + ($key + 1)) : ($key + 1);
                $nestedData['id'] = $counter;
                $nestedData['name'] = $row->company_name;
                $nestedData['email'] = $row->email;
                $nestedData['mobile'] = $row->dialcode.$row->mobile;
                
                $nestedData['created_at'] = displaydate($row->created_at);
                $checked = ($row->active) ? "checked" : "";
                $nestedData['total_competetion'] = $row->contests_count;

                $status = '<label class="custom-control custom-switch custom-switch-md">
                <input class="custom-control-input" type="checkbox" ' . $checked . ' data-role="active-switch" data-href="' . url('admin/company_change_status/' . $row->id ) . '" />
                <span class="custom-control-label"></span>
            </label>';
            	$nestedData['status'] = $status;

                $action = '<div class="table-action_btns"><a class="secondary" href="'.url('admin/company/edit/'.$row->id).'"><i class="flaticon-edit-fill-2"></i></a><a class="primary" href="javascript:;" onclick="showDeleteModal('. $row->id .')"><i class="flaticon-delete"></i></a></div>';
                $nestedData['action'] = $action; 
                $data[] = $nestedData;
            }
        }

        $json_data = [
            "draw" => intval($request->input('draw')),
            "recordsTotal" => intval($totalData),
            "recordsFiltered" => intval($totalFiltered),
            "data" => $data,
        ];

        echo json_encode($json_data);
    }
    public function getData(Request $request)
    {
        $columns = [
            0 => 'id',
            1 => 'company_name',
            2 => 'email',
            3 => 'mobile',
            4 => 'contests_count',
            5 => 'created_at',
            6 => 'active',
            7 => 'action'
        ];

        $query = Company::where('deleted', 0)->withCount('contests');

        $totalData = $query->count();

        $search = $request->input('search.value');
        if (!empty($search)) {
            $query->where(function ($q) use ($search) {
                $q->where('company_name', 'ILIKE', "%{$search}%")
                ->orWhere('email', 'ILIKE', "%{$search}%")
                ->orWhere('mobile', 'ILIKE', "%{$search}%");
            });
        }

        $totalFiltered = $query->count();

        $limit = $request->input('length');
        $start = $request->input('start');
        $orderCol = $columns[$request->input('order.0.column')] ?? 'created_at';
        $dir = $request->input('order.0.dir') ?? 'desc';

        $records = $query->offset($start)
                        ->limit($limit)
                        ->orderBy($orderCol, $dir)
                        ->get();

        $data = [];
        foreach ($records as $index => $row) {
            $nestedData['id'] = $start + $index + 1;
            $nestedData['name'] = $row->company_name;
            $nestedData['email'] = $row->email;
            $nestedData['mobile'] = $row->dialcode . $row->mobile;
            $nestedData['total_competetion'] = $row->contests_count;
            $nestedData['created_at'] = displaydate($row->created_at);

            $checked = $row->active ? "checked" : "";
            $nestedData['status'] = '<label class="custom-control custom-switch custom-switch-md">
                <input class="custom-control-input" type="checkbox" ' . $checked . ' data-role="active-switch" data-href="' . url('admin/company_change_status/' . $row->id ) . '" />
                <span class="custom-control-label"></span>
            </label>';

            $nestedData['action'] = '<div class="table-action_btns">
                <a class="secondary" href="'.url('admin/company/edit/'.$row->id).'"><i class="flaticon-edit-fill-2"></i></a>
                <a class="primary" href="javascript:;" onclick="showDeleteModal('. $row->id .')"><i class="flaticon-delete"></i></a>
            </div>';

            $data[] = $nestedData;
        }

        return response()->json([
            "draw" => intval($request->input('draw')),
            "recordsTotal" => $totalData,
            "recordsFiltered" => $totalFiltered,
            "data" => $data,
        ]);
    }


    public function create($id = null)
    {
    	$page_heading = 'Create Company';
    	$company = "";
    	if($id !=null) {
    		$company = Company::find($id); //print_r($company);
    	}
    	$country = \App\Models\Country::get();
    	return view('admin.company.form', compact('page_heading','company','country'));
    }
    public function save(Request $request)
    {
        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $redirectUrl = '';

        $validator = Validator::make($request->all(), [
            'company_name' => 'required',
        ]);
        if ($validator->fails()) {
            $status = "0";
            $message = "Validation error occured";
            $errors = $validator->messages();
        } else {
            $input = $request->all();
            $check_exist = Company::where(['deleted' => 0, 'company_name' => $request->company_name])->where('id', '!=', $request->id)->get()->toArray();
            if (empty($check_exist)) {
                $ins = [
                    'company_name' => $request->company_name,
                    'email' => $request->email,
                    'website' => $request->website,
                    'dialcode' => $request->dialcode,
                    'mobile' => $request->mobile,
                    'website' => $request->website,
                    'telephone' => $request->telephone,
                    'location' => $request->location,
                    'latitude' => $request->latitude,
                    'longitude' => $request->longitude,

                    'updated_at' => gmdate('Y-m-d H:i:s'),
                   
                    'unique_id'=>time(),
                    'deleted'=>0,
                    'country_id'=>$request->country_id
                   
                    
                ];

                if($request->file("logo")){
                    $response = image_save($request->logo,'company'); 
                    if ($response['status']) {
                    	 $ins['logo'] = $response['link'];
                    }
                }
                
                if ($request->id != "") {
                    $cmpany = Company::find($request->id);
                    $cmpany->update($ins);
                    $status = "1";
                    $message = "Company updated succesfully";
                } else {
                    $ins['created_uid'] = session("user_id");
                    $ins['created_at'] = gmdate('Y-m-d H:i:s');
                    $ins['active'] = 1;
                    Company::create($ins);
                    $status = "1";
                    $message = "Company added successfully";
                }
            } else {
                $status = "0";
                $message = "Name should be unique";
                $errors['name'] = $request->company_name . " already added";
            }

        }
        echo json_encode(['status' => $status, 'message' => $message, 'errors' => $errors]);
    }

    public function delete(Request $request)
    {
    	
    	$record = Company::find($request->id);
        if($record){
            $record->deleted=1;
            $record->save();
            return response()->json(['success' => true, 'message' => "Company has been deleted successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    	
    }
    public function changeStatus(Request $request)
    {
    	
    	$record = Company::find($request->id);
        if($record){
            $record->active= !$record->active;
            $record->save();
            return response()->json(['success' => true, 'message' => "Company status updated successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    	
    }
}