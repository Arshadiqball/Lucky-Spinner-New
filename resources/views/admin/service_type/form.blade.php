@extends('admin.layouts.master')
@section('headerFiles')
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/datatables.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/jqvalidation/custom-jqBootstrapValidation.css') }}">
    <link href="{{ asset('admin-assets/plugins/notification/toastr/toastr.min.css') }}" rel="stylesheet" type="text/css" />
    <!-- END GLOBAL MANDATORY STYLES -->    
    <style type="text/css">
        .error{
            color: red;
            display: block;
        }

    </style>
    <style type="text/css">
            .card {
                padding: 10px;
                margin-bottom: 20px;
            }

            .fa-times-circle-o {
                float: right;
                color: red;
                margin-top: 0px;
            }

            .fa-times-circle {
                float: right;
                color: red;
            }
        </style>
@endsection

@section('content')

<div class="container">
    <div class="page-header">
        <div class="page-title">
            <h3>{{ $page_title }}</h3>
        </div>
    </div>

    <div class="row layout-spacing ">
        @if ( session('error'))
            <div class="alert alert-danger alert-dismissable custom-danger-box" style="margin: 15px;">
                <a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>
                <strong> {{ session('error') }} </strong>
            </div>
        @endif

        <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12  layout-spacing">
            <div class="statbox widget box box-shadow">
                
                <div class="widget-content widget-content-area">
                    <form method="post" action="{{route('admin.service_types.save')}}" id="admin-form" enctype="multipart/form-data">
                        <input type="hidden" name="id" value="{{ $service_type->id }}">
                        @csrf
                        <div class="row  d-flex justify-content-between align-items-center">
                            <div class="col-md-6 form-group">
                                <label>Name en *</label>
                                <input type="text" name="name_en" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$service_type->name_en}}" placeholder="Service Type Name En" required>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Name ar</label>
                                <input type="text" name="name_ar" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$service_type->name_ar}}" placeholder="Service Type Name Ar">
                            </div>
                            <div class=" col-md-6 form-group" >
                                <label>Select Parent</label>
                                <select name="parent_id" class="form-control">
                                    <option value="">None</option>
                                    @foreach($all_types as $type)
                                    <option {{($type->id == $service_type->parent_id)?'selected':''}}  value="{{$type->id}}">{{$type->name_en}}</option>
                                    @endforeach;
                                </select>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Sort Order</label>
                                <input type="number" name="sort_order" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$service_type->sort_order ?  $service_type->sort_order : 1}}" min="1">
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Status</label>
                                <select name="status" class="form-control">
                                    <option <?= $service_type->status == 1 ? 'selected' : '' ?> value="1">Active</option>
                                    <option <?= $service_type->status == 0 ? 'selected' : '' ?> value="0">In Active</option>
                                </select>
                            </div>
                            <div class="col-md-6 form-group">
                            </div>

                            <div class="col-md-6 form-group">
                                <label>Upload Thumbnail (270 X 250) @if ($service_type->thumbnail != '') <a target="blank" href="{{ $service_type->thumbnail }}"><i class="flaticon-eye"></i></a> @endif</label>
                                <div class="custom-file">
                                    <input type="file" class="custom-file-input jqv-input" name="thumbnail"
                                        data-role="file-image" data-width="320" data-height="200" data-preview="image-preview" 
                                        <?= $service_type->id == '' ? 'data-jqv-required="true"' : '' ?> name="image" id="product-image" accept=".jpg, .jpeg, .png">
                                    <label class="custom-file-label" for="customFile">Choose file</label>
                                </div>
                            </div>
                            <div  class="col-md-6 form-group" >
                            @if ($service_type->thumbnail)
                                <img id="image-preview" style="width:100px; height:90px;" class="img-responsive mb-2"  data-image="{{public_url()}}{{ $service_type->thumbnail }}" src="{{public_url()}}{{ $service_type->thumbnail }}">
                              @endif
                              </div>

                              <div class="col-md-6 form-group">
                                <label>Upload  Icon (270 X 250) @if ($service_type->icon != '') <a target="blank" href="{{ $service_type->icon }}"><i class="flaticon-eye"></i></a> @endif</label>
                                <div class="custom-file">
                                    <input type="file" class="custom-file-input jqv-input" name="icon"
                                        data-role="file-image" data-width="320" data-height="200" data-preview="image-preview" 
                                        <?= $service_type->id == '' ? 'data-jqv-required="true"' : '' ?> name="image" id="product-image" accept=".jpg, .jpeg, .png">
                                    <label class="custom-file-label" for="customFile">Choose file</label>
                                </div>
                            </div>
                            <div  class="col-md-6 form-group" >
                            @if ($service_type->icon)
                                <img id="image-preview" style="width:100px; height:90px;" class="img-responsive mb-2"  data-image="{{public_url()}}{{ $service_type->icon }}" src="{{public_url()}}{{ $service_type->icon }}">
                              @endif
                              </div>

                            <div class="col-md-6 form-group">
                                <label for="t-text">Description En</label>
                                <textarea id="desc_en" name="desc_en" class="form-control description">{{ $service_type->desc_en  }}</textarea>
                            </div>
                            <div class="col-md-6 form-group">
                                <label for="t-text">Description Ar</label>
                                <textarea id="desc_ar" name="desc_ar" dir="rtl" class="form-control description float-end property_desc_ar">{{ $service_type->desc_ar  }}</textarea>
                            </div>

                            <br />
                            <!-- <div class="col-md-12 form-group">
                                <label class="control-label" for="formGroupExampleInput">Price</label>
                                <input type="text" class="form-control boxed" placeholder="" name="price" value="" maxlength="60" value="{{ $service_type->price  }}" />
                                <div class="error"></div>
                            </div> -->

                            <div id="dynamicNewQues1" class="row col-md-12 form-group"></div>
                            <br />
                            <div class="row dynamicPrices col-md-12 form-group" id="dynamicPrices"></div>
                            <div >

                            <div class="col-md-12 form-group">
                                <div class="form-group">
                                    <h3 class="tile-title" id="how-it-work">Banner Images
                                        <i class="btn btn-button-7 add_baner" style="float: right;" aria-hidden="true"> Add More</i> 
                                    </h3>
                                </div>
                            </div>
                            <div class="col-md-12 form-group">
                                
                                <div id="dynamicBanerImage" >
                                </div>
                                <div class="row">
                                    <div class="col-md-6 row">
                                        @if($service_type->webimage_array)
                                        <div class="col-md-12">
                                            <label class="control-label">Web Images</label>
                                        </div>
                                            @foreach (json_decode($service_type->webimage_array) as $key => $webimage)
                                                @if ($webimage)
                                                <div class="col-md-6">
                                                    <img  style="width:100px; height:90px;" class="img-responsive mb-2"  data-image="{{public_url()}}{{ $webimage }}" src="{{public_url()}}{{ $webimage }}">
                                                </div>
                                                @endif
                                            @endforeach
                                        @endif
                                    </div>
                                    <div class="col-md-6 row">
                                        @if($service_type->appimage_array)
                                        <div class="col-md-12">
                                            <label class="control-label">App Images</label>
                                        </div>
                                            @foreach (json_decode($service_type->appimage_array) as $key => $appimage)
                                                @if ($appimage)
                                                <div class="col-md-6">
                                                    <img  style="width:100px; height:90px;" class="img-responsive mb-2"  data-image="{{public_url()}}{{ $appimage }}" src="{{public_url()}}{{ $appimage }}">
                                                </div>
                                                @endif
                                            @endforeach
                                        @endif
                                    </div>
                                </div>

                            </div>
                            <div class="col-md-12 form-group mt-5">
                                <div class="row">
                                    <div class="col-md-12">
                                        <div class="form-group">
                                            <h3 class="tile-title" id="how-it-work">How it's works 
                                                <i class="btn btn-button-7 add_hwork" style="float: right;" aria-hidden="true"> Add More</i> 
                                            </h3>
                                        </div>
                                    </div>
                                    <div class="col-md-12 form-group">
                                        <div class id="dynamicForms">
                                            @php
                                            $ke = 0;
                                            @endphp
                                            @if($service_type->work_details_array && json_decode($service_type->work_details_array))
                                                @foreach (json_decode($service_type->work_details_array) as $key => $work_detail)
                                                    <div class="card hcard" id="{{$ke}}">
                                                        <h3><i class="btn btn-danger fa fa-times-circle-o" for="{{$ke}}" delete="0" aria-hidden="true"> - </i></h3>
                                                        <div class="row">
                                                            <div class="col-md-6">
                                                                <label class="control-label">Title *</label>
                                                                <input type="text" name="work[{{$ke}}][work_title]" value="{{ $work_detail->work_title }}" class="form-control" required>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <label class="control-label">Description *</label>
                                                                <textarea name="work[{{$ke}}][work_decription]" class="form-control editor" id="ed-{{$key}}" required>{{ $work_detail->work_decription }}</textarea>
                                                            </div>
                                                        </div>
                                                        <div class="row">
                                                            <div class="col-md-6">
                                                                <label class="control-label">Icon *</label>
                                                                <input type="file" class="form-control" name="work[{{$ke}}][work_image]" accept=".jpg, .png, .jpeg" required>
                                                            </div>
                                                            <div class="col-md-6">
                                                                @if ($work_detail->work_image)
                                                                    <img id="image-preview" style="width:100px; height:90px;" class="img-responsive mb-2"  data-image="{{public_url()}}{{ $work_detail->work_image }}" src="{{public_url()}}{{ $work_detail->work_image }}">
                                                                @endif
                                                            </div>
                                                        </div>
                                                    </div>
                                                    @php
                                                    $ke = $ke + 1;
                                                    @endphp
                                                @endforeach
                                            @endif
                                            
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="col-md-12 form-group mt-5">
                                <div class="row">
                                    <div class="col-md-12">
                                        <div class="form-group">
                                            <h3>Homepage Banner</h3>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <input type="file" class="form-control boxed formImage" id="banner_image" for="imagePreviewHomepage" placeholder="" name="banner_image" accept=".jpg, .png, .jpeg" value="" />
                                            <p>Accepts .jpg, .jpeg, .png formats only.</p>
                                        </div>
                                    </div>
                                    <div class="col-md-2">
                                        <div class="form-group">
                                            @if ($service_type->banner_image)
                                                <img id="image-preview" style="width:100px; height:90px;" class="img-responsive mb-2"  data-image="{{public_url()}}{{ $service_type->banner_image }}" src="{{public_url()}}{{ $service_type->banner_image }}">
                                            @else

                                                <img src="{{ asset('admin-assets/assets/img/placeholder.jpg') }}" class="previewImage" style="width:100px; height:90px;" id="imagePreviewHomepage" />
                                            @endif
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="col-md-12 form-group mt-5">
                                <div class="form-group">
                                    <h3 class="tile-title" >Baytik Safty 
                                        <i class="btn btn-button-7 fa fa-plus-circle" id="add_safty" style="float: right;" aria-hidden="true"> Add More</i> 
                                    </h3>
                                </div>
                            </div>
                            <div class="col-md-12 form-group">
                                <div class="form-group">
                                    <div id="safty-holder">
                                        @if($service_type->safty_array && json_decode($service_type->safty_array))
                                            @foreach (json_decode($service_type->safty_array) as $key => $safty)
                                                <div class="col-md-12 mt-3">
                                                    <div class="row">
                                                        <div class="col-md-9">
                                                            <input type="text" name="safty_array[]" value="{{$safty}}" class="form-control" placeholder="Enter Safty Text" required>
                                                        </div>
                                                        <div class="col-md-3">
                                                            <button type="button" class="btn btn-danger removesafaty"><i class="fa fa-minus">-</i></button>
                                                        </div>
                                                    </div>
                                                </div>
                                            @endforeach
                                        @endif
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-12 form-group mt-5">
                                <div class="form-group">
                                    <h3 class="tile-title" >Notes
                                        <i class="btn btn-button-7 fa fa-plus-circle" id="add_note" style="float: right;" aria-hidden="true"> Add More</i> 
                                    </h3>
                                </div>
                            </div>
                            <div class="col-md-12 form-group">
                                <div class="form-group">
                                    <div id="note-holder">
                                        @if($service_type->notes_array && json_decode($service_type->notes_array))
                                            @foreach (json_decode($service_type->notes_array) as $key => $notes)
                                                <div class="col-md-12 mt-3">
                                                    <div class="row">
                                                        <div class="col-md-9">
                                                            <input type="text" name="notes_array[]" value="{{$notes}}" placeholder="Enter Notes Text" class="form-control" required>
                                                        </div>
                                                        <div class="col-md-3">
                                                            <button type="button" class="btn btn-danger removenote"><i class="fa fa-minus">-</i></button>
                                                        </div>
                                                    </div>
                                                </div>
                                            @endforeach
                                        @endif
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-12 form-group mt-5">
                                <div class="row">
                                    <div class="form-group col-md-6">
                                        <label class="control-label title-padd" for="formGroupExampleInput">Custom URL <span style="text-transform: lowercase;">({{route('home')}})</span></label>
                                        <input class="form-control"  name="slug_custom_url" id="slug_custom_url" value="{{ $service_type->slug_custom_url  }}" placeholder="Dont use special characters and spaces" />
                                        <div class="error"></div>
                                    </div>

                                    <div class="form-group col-md-6">
                                        <label class="control-label title-padd" for="formGroupExampleInput">Meta Title</label>
                                        <input class="form-control" name="meta_title" id="meta_title" value="{{ $service_type->meta_title  }}" />
                                        <div class="error"></div>
                                    </div>

                                    <div class="form-group col-md-6">
                                        <label class="control-label title-padd" for="formGroupExampleInput">Meta Keyword</label>
                                        <input class="form-control" name="meta_keyword" id="meta_keyword" value="{{ $service_type->meta_keyword  }}" />
                                        <div class="error"></div>
                                    </div>

                                    <div class="form-group col-md-6">
                                        <label class="control-label title-padd" for="formGroupExampleInput">Meta Description</label>
                                        <textarea class="form-control" name="meta_description" id="meta_description">{{ $service_type->meta_description  }}</textarea>
                                        <div class="error"></div>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-12 text-center mt-3">
                                <button type="submit" class="mt-4 btn btn-button-7">Submit</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        
    </div>

</div>

@endsection

@section('footerJs')
<script src="{{ asset('admin-assets/plugins/jqvalidation/jqBootstrapValidation-1.3.7.min.js') }}"></script>
<script src="{{ asset('admin-assets/plugins/jqvalidation/jqBootstrapValidation-1.3.7.min.js') }}"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-validate/1.19.3/jquery.validate.js"></script>
<script>
    $("#add_safty").click(function () {
        var html =`
        <div class="col-md-12 mt-3">
            <div class="row">
                <div class="col-md-9">
                    <input type="text" name="safty_array[]" class="form-control" placeholder="Enter Safty Text" required>
                </div>
                <div class="col-md-3">
                    <button type="button" class="btn btn-danger removesafaty"><i class="fa fa-minus">-</i></button>
                </div>
            </div>
        </div>
        `;
          
        $("#safty-holder").append(html);
    });
    $("body").on("click", ".removesafaty", function () {
        $(this).parent().parent().remove();
    });
    $("#add_note").click(function () {
        var html =`
            <div class="col-md-12 mt-3">
                <div class="row">
                    <div class="col-md-9">
                        <input type="text" name="notes_array[]"  placeholder="Enter Notes Text" class="form-control" required>
                    </div>
                    <div class="col-md-3">
                        <button type="button" class="btn btn-danger removenote"><i class="fa fa-minus">-</i></button>
                    </div>
                </div>
            </div>
            `;
        $("#note-holder").append(html);
    });
    $("body").on("click", ".removenote", function () {
        $(this).parent().parent().remove();
    });
    $(document).delegate(".deleteAnswer", "click", function (e) {
        rowid = $(this).attr("for");
        $(".deleteClass" + rowid).remove();
    });
    $(document).delegate(".addAnswer", "click", function (e) {
        var dt = new Date();
        var currentRow = dt.getHours() + "" + dt.getMinutes() + "" + dt.getSeconds() + "" + dt.getMilliseconds();
        var conveniancecount = $(".deleteAnswer").length;
        nextElement = parseInt(conveniancecount) + 1;
        //alert(currentRow);
        rowid = $(this).attr("for");
        //currentRow  = parseInt(rowid)+1;
        var html = '  <div class="col-md-4 deleteClass' + currentRow + '"">';
        html += ' <div class="form-group">';
        html += '   <label class="control-label">Select Where all you need this service</label>';
        html += '<select class="c-select form-control boxed" name="txtServiceNeed[]" id="txtServiceNeed">';
        html += '<option value="0">No Need</option>';
        html += "</select>";

        html += "    </div> ";
        html += " </div>";

        html += '  <div class="col-md-4 deleteClass' + currentRow + '"">';
        html += ' <div class="form-group">';

        html += "    </div> ";
        html += " </div>";

        html += '  <div class="col-md-2 deleteClass' + currentRow + '"">';
        html += ' <div class="form-group">';
        html += '   <label class="control-label">Price</label>';
        html +=
            ' <input type="text" class="form-control boxed answerBox answerBoxVal dynamicValues" placeholder="Price" name="txtOptionPrice[]" value="" onkeypress="return ((event.charCode >= 48 && event.charCode <= 57) || event.charCode ==46)" maxlength="7"> ';
        html += "    </div> ";
        html += " </div>";

        html += '  <div class="col-md-2 deleteClass' + currentRow + '">';
        html += ' <div class="form-group">';
        html += '   <label class="control-label">Delete</label><br>';
        html += '<a class="btn btn-primary deleteAnswer" href="javascript:void(0)" title="delete answer options" for="' + currentRow + '"" id="btn_delete_answer"><i class="fa fa-lg fa-minus"></i></a> ';
        html += "    </div> ";
        html += " </div>";

        $("#dynamicPrices" + rowid).append(html);
        //$("#dynamicAnswer"+rowid).html(html);
    });
    
    var j = 0;

    $(document).delegate("#btnRegister", "click", function (e) {
        $("#categoryForm").submit();
    });
    $(document).delegate("#cancelBtn", "click", function (e) {
        alert();
        $("#cityForm")[0].reset();
    });
    
    $("#categoryIcon").change(function () {
        var fileExtension = ["jpeg", "jpg", "png"];
        if ($.inArray($(this).val().split(".").pop().toLowerCase(), fileExtension) == -1) {
            $("#categoryIcon").val("");
            swal("Sorry!", "You are trying to upload an invalid file.", "error");
            return false;
        }
        readURL(this, "imagePreview");
    });
    $("#categoryImage").change(function () {
        var fileExtension = ["jpeg", "jpg", "png"];
        if ($.inArray($(this).val().split(".").pop().toLowerCase(), fileExtension) == -1) {
            $("#categoryImage").val("");
            swal("Sorry!", "You are trying to upload an invalid file.", "error");
            return false;
        }
        readURL(this, "imagePreview2");
    });
    $("#categoryThumb").change(function () {
        var fileExtension = ["jpeg", "jpg", "png"];
        if ($.inArray($(this).val().split(".").pop().toLowerCase(), fileExtension) == -1) {
            $("#categoryThumb").val("");
            swal("Sorry!", "You are trying to upload an invalid file.", "error");
            return false;
        }
        readURL(this, "imagePreview3");
    });
    var id =  "{{ $ke ? $ke : 0}}";
    $(".add_hwork").click(function () {
        var html =
            `<div class="card hcard" id="`+id+`">
                <h3><i class="btn btn-danger fa fa-times-circle-o" for="`+id+`" delete="0" aria-hidden="true"> - </i></h3>
                <div class="row">
                    <div class="col-md-6">
                        <label class="control-label">Title *</label>
                        <input type="text" name="work[`+id+`][work_title]" class="form-control" required>
                    </div>
                    <div class="col-md-6 mb-4">
                        <label class="control-label">Description *</label>
                        <textarea name="work[`+id+`][work_decription]" class="form-control editor" id="ed-`+id+`" required></textarea>
                    </div>
                    <div class="col-md-6">
                        <label class="control-label">Icon *</label>
                        <input type="file" class="form-control" name="work[`+id+`][work_image]" accept=".jpg, .png, .jpeg" required>
                    </div>
                </div>
                <div class="row">
                </div>
            </div>`;
        id = id + 1;

        $("#dynamicForms").append(html);
    });
    $(document).delegate(".fa-times-circle-o", "click", function (e) {
        var id = $(this).attr("for");
        var isDelete = $(this).attr("delete");
        alert(isDelete);
        if (isDelete > 0) deleteThis(id, isDelete);
        else $("#" + id).remove();
    });

    function deleteThis(id, isDelete) {
        swal({
            title: "Are you sure?",
            text: "Once deleted, you will not be able to recover this data!",
            icon: "warning",
            buttons: true,
            dangerMode: true,
        }).then((willDelete) => {
            if (willDelete) {
                if (id > 0 && isDelete > 0) {
                    $.ajax({
                        url: "https://vhelptechnologies.com/admin/C_admin/deleteHowItsWork",
                        type: "post",
                        data: {
                            h_id: id,
                        },
                        success: function (data) {
                            if (data > 0) {
                                swal("Well done!", "Data deleted successfully!", "success");
                                $("#" + id).remove();
                            } else {
                                swal("Sorry!", "Failed to save! Try again later", "error");
                            }
                        },
                    });
                } else {
                    $("#" + id).remove();
                }
            }
        });
    }
    $("#txtParent").change(function () {
        txtParent = $("#txtParent").val();
        if (txtParent > 0) {
            $("#how-it-work").hide();
            $(".hcard").remove();
            $(".add_baner").hide();
        } else {
            $("#how-it-work").show();
            $(".add_baner").show();
        }
    });
</script>
<script type="text/javascript">
    $(document).ready(function () {
        $("#how-it-work").show();
        $(".add_baner").show();
    });
</script>
<script type="text/javascript">
    $(".add_baner").click(function () {
        j++;
        var html =
            `<div class="row mt-4" id="b`+j+`">
                <div class="col-md-4">
                    <div class="form-group">
                        <label class="control-label">Banner for web(1500 X 350 ) *</label>
                        <input type="file" class="form-control boxed formImage"  placeholder="" name="webImage[]" for="imagePreview_1_`+j+`" accept=".jpg, .png, .jpeg" value="" required>
                        <p>Accepts .jpg, .jpeg, .png formats only.</p> 
                    </div> 
                </div>
                <div class="col-md-2">
                    <div class="form-group">
                        <img src="{{ asset('admin-assets/assets/img/placeholder.jpg') }}"   style="width:100px; height:90px;" class="previewImage" id="imagePreview_1_`+j+`">
                    </div> 
                </div>
                <div class="col-md-4">
                    <div class="form-group">
                        <label class="control-label">Banner for app (1024 X 350 ) *</label>
                        <input type="file" class="form-control boxed formImage" for="imagePreview_2_`+j+`"  placeholder="" name="appImage[]" accept=".jpg, .png, .jpeg" value="" required>
                        <p>Accepts .jpg, .jpeg, .png formats only.</p> 
                    </div> 
                </div>
                <div class="col-md-1">
                    <div class="form-group">
                        <img src="{{ asset('admin-assets/assets/img/placeholder.jpg') }}"  style="width:100px; height:90px;" class="previewImage" id="imagePreview_2_`+j+`">
                    </div> 
                </div>
                <div class="col-md-1">
                    <div class="form-group">
                        <h3> <i class="btn btn-danger fa-times-circle " for="`+j+`" delete="1" aria-hidden="true">-</i></h3>
                    </div> 
                </div>
            </div>`;
        $("#dynamicBanerImage").append(html);
    });
    
    $(document).delegate(".fa-times-circle", "click", function (e) {
        var id = $(this).attr("for");
        $("#b" + id).remove();
    });
    $(document).delegate(".deleteThis", "click", function (e) {
        var id = $(this).attr("for");
        $.ajax({
            url: "https://vhelptechnologies.com/admin/c_admin/deleteBanerImage",
            type: "post",
            data: {
                id: id,
            },
            success: function (data) {
                if (data == 1) {
                    swal("Well done!", "Data deleted successfully!", "success");
                    $("#" + id).remove();
                } else if (data == -1) {
                    swal("Sorry!", "Failed to delete baner image", "error");
                }
            },
        });
    });

    function readURL(input, imageId) {
        if (input.files && input.files[0]) {
            var reader = new FileReader();
            reader.onload = function (e) {
                $("#" + imageId).attr("src", e.target.result);
            };
            reader.readAsDataURL(input.files[0]);
        }
    }
    // $(".formImage").change(function()
    // {
    //   readURL(this,'imagePreviewHomepage')
    // });
    $(".deleteHomepageBanner").on("click", function () {
        var id = $(this).attr("for");
        $.ajax({
            url: "https://vhelptechnologies.com/admin/c_admin/deleteHomepageBanner",
            type: "post",
            data: {
                id: id,
            },
            dataType: "json",
            success: function (data) {
                if (data.status == 1) {
                    swal("Well done!", "Data deleted successfully!", "success");
                    $("#imagePreviewHomepage").attr("src", "");
                } else if (data.status == -1) {
                    swal("Sorry!", "Failed to delete baner image", "error");
                }
            },
        });
    });
    $(".deleteBannerThis").on("click", function () {
        var id = $(this).attr("for");
        var serviceid = $(this).attr("serviceid");
        $.ajax({
            url: "https://vhelptechnologies.com/admin/c_admin/deleteBanerImage",
            type: "post",
            data: {
                id: id,
                serviceid: serviceid,
            },
            dataType: "json",
            success: function (data) {
                if (data.status == 1) {
                    swal("Well done!", "Data deleted successfully!", "success");
                    $("#" + id).remove();
                } else if (data.status == -1) {
                    swal("Sorry!", "Failed to delete baner image", "error");
                }
            },
        });
    });
    $(".formImage").change(function (e) {
        var id = $(this).attr("for");
        // alert(id);
        readURL(this, id);
    });

    $("#slug_custom_url").bind("keyup keypress blur", function () {
        var myStr = $(this).val();
        myStr = myStr.toLowerCase();
        //myStr=myStr.replace(/(^\s+|[^a-zA-Z0-9 ]+|\s+$)/g,"");   //this one
        myStr = myStr.replace(/\s+/g, "-");

        $("#slug_custom_url").val(myStr);
    });

    function readURL(input, previewControl) {
        if (input.files && input.files[0]) {
            var reader = new FileReader();

            reader.onload = function (e) {
                $("#" + previewControl).attr("src", e.target.result);
            };

            reader.readAsDataURL(input.files[0]);
        }
    }
</script>


@endsection