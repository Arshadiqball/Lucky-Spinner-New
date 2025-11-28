@extends('admin.layouts.master')
@section('headerFiles')
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/datatables.css') }}">
    <link rel="stylesheet" type="text/css"
        href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">
    <link rel="stylesheet" type="text/css"
        href="{{ asset('admin-assets/plugins/jqvalidation/custom-jqBootstrapValidation.css') }}">
    <link href="{{ asset('admin-assets/plugins/notification/toastr/toastr.min.css') }}" rel="stylesheet"
        type="text/css" />
    <!-- END GLOBAL MANDATORY STYLES -->
    <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
    <style type="text/css">
        .error {
            color: red;
            display: block;
        }

        .select2-container .select2-selection--multiple {
            width: 100%;
        }
        .dis_round {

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

            <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12  layout-spacing">
                <div class="statbox widget box box-shadow">

                    <div class="widget-content widget-content-area">

                        <form method="post" class="form-validate" enctype="multipart/form-data">
                            @csrf

                            <div class="col-sm-12">
                                <h4>Live Stream : {{$contest->name}} 
                                    @if($contest->company) ({{$contest->company->company_name}}) @endif</h4>
                                <iframe width="100%" height="500" src="{{ $contest->live_link }}"></iframe>

                            </div>
                            <div class="col-sm-12">
                                <a target="_blank" href="{{route('admin.contest.winners',$contest->id)}}"  class="btn btn-danger">View Winners</a>

                                 @if($contest->timer!=null)
                                @php
                                $settings = \App\Models\ContactUsSetting::first();
                                $seconds  = $settings->round_duration;
                                 $endsin =    web_date_in_timezone(date('Y-m-d H:i:s',strtotime($contest->timer."+".$seconds." seconds")),'Y-m-d H:i:s');
                                @endphp

                                @else
                                @php $endsin = "" @endphp
                                @endif

                                <div class="table-responsive position-relative">
                               
                                    <table class="table table-bordered" width="100%">
                                        <thead>
                                            <tr>
                                                <th>Rounds</th>
                                                <th>Ads</th>
                                                <th class="align-center">Action {{$contest->current_round_id}}</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            @if(!empty($contest_rounds))

                                            @foreach($contest_rounds as $key =>$row)
                                            <tr class="@if($key == $contest->current_round_id ){{'wee'}} @else{{'dis_round'}} @endif">
                                                <td>{{$key+1}}</td>
                                                <td>
                                                    @if($row->file_type == 'link')
                                                    <iframe width="200" height="200" src="{{$row->ads}}"></iframe>
                                                    @elseif($row->file_type == 'image')
                                                    <img src="{{get_uploaded_image_url($row->file_name,'contest_image_upload_dir')}}" width="50" height="50">
                                                    @else
                                                    <a href="{{get_uploaded_image_url($row->file_name,'contest_image_upload_dir')}}" target="blank">View</a>
                                                    @endif
                                                </td>
                                                <td class="align-center">
                                                    <ul class="table-controls ">
                                                        @if( ($contest->current_round_id == $row->round_id ) || ($row->round_id > 1 && ($contest->current_round_id==$row->round_id-1) && $contest_rounds[$row->round_id-2]->result!="" ) || ($row->round_id ==1)  )


                                                            @if(!$row->start)
                                                            <li class="actbn_btns"><a href="javascript:;" onclick="startRound('{{ $row->id }}','{{$row->contest_id}}')" class="btn btn-success">Start </a></li>
                                                            @endif
                                                        @endif
                 
                                                      
                                                        @if($row->result && !$row->play)
                                                        @if($contest->current_round_id==$row->round_id)
                                                        <li class="actbn_btns"><a  href="javascript:;" onclick="playAds('{{ $row->id }}','{{$row->contest_id}}')"  class="btn btn-warning play{{$row->id}}">Play Ads</a></li>
                                                        @endif
                                                        @endif
                                                       
                                                      @if( ($contest->current_round_id == $row->round_id ) || ($row->round_id > 1 && ($contest->current_round_id==$row->round_id-1) && $contest_rounds[$row->round_id-2]->result!="" ) || ($row->round_id ==1)  )

                                                        @if(!$row->result)
                                                        <li class="actbn_btns"><a href="javascript:;" onclick="announceWinner('{{ $row->id }}','red','{{$row->contest_id}}')"  style="background-color:#e7515a !important;"  class="btn btn-danger">Red</a></li>
                                                        <li class="actbn_btns"><a href="javascript:;" onclick="announceWinner('{{ $row->id }}','blue','{{$row->contest_id}}')"   class="btn btn-info">Blue</a></li>
                                                        @endif
                                                        @endif
                                                        



                                                         @if($row->result)
                                                    <span class="badge badge-pill @if($row->result=="red") badge-danger @else badge-info @endif"> Result:{{ucfirst($row->result)}}</span>
                                                        
                                                        <li><a  href="{{route('admin.contest.round_results',$row->id)}}"  class="btn btn-secondary" target="_blank">Round results</a></li>
                                                        @endif
                                                    </ul>
                                            </td>
                                            </tr>
                                            @endforeach

                                            @endif
                                        </tbody>
                                    </table>
                                      @if($contest->contest_status==1)
                                    <div class="timer_showhide" id="timingstarts" ></div>
                                      @endif
                                </div>


    <!-- @php $totalround = $contest_rounds->count();  @endphp
    @if($contest->current_round_id == $contest_rounds->count() && $contest_rounds[$totalround-1]->result !=null && $contest->contest_status !=2)
    <a target="_blank"   class="btn btn-secondary announceFinalWinner actbn_btns">Announce Final Result</a>

    @endif -->
    @php 
        $totalround = $contest_rounds->count();
        $lastRound = $contest_rounds->values()->get($totalround - 1);
    @endphp

    <!-- @if(
        $contest->current_round_id == $totalround &&
        $lastRound && $lastRound->result != null &&
        $contest->contest_status != 2
    )
        <a target="_blank" class="btn btn-secondary announceFinalWinner actbn_btns final-winner-btn">Announce Final Result</a>
    @endif -->
    @if(
         $lastRound->result != null &&
        $contest->contest_status != 2
    )
        <a target="_blank" class="btn btn-secondary announceFinalWinner actbn_btns final-winner-btn">Announce Final Result</a>
    @endif



    @if($contest->contest_status ==2)
        <form action="#" method="post">
            <div class="row">
            <div class="col-sm-6">
            <input type="url" name="completed_video" value="{{$contest->completed_video}}" id="completed_video" class="form-control" placeholder="Enter completed youtube link here" required>
            </div>
            <div class="col-sm-2">
            <input type="button" name="Save" value="Save"  id="completed_video_form" class="btn btn-danger">
        </div>
    </div>
        </form>
    @endif
    </div>
                            </div>

                        </form>

                    </div>
                </div>
            </div>

        </div>

    </div>

     <!-- Delete Modal -->
    <div class="modal fade" id="deleteModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
        aria-hidden="true">
        <div class="modal-dialog" role="document">
            <form method="post" class="form-validate form-delete" method="post">
                @csrf
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="exampleModalLabel">Start Round</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        Are you sure you want to start this round?
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                        <button type="button" class="btn btn-danger deleteRecord">Yes</button>
                    </div>
                    <input type="hidden" name="id" id="id" value="">
                    <input type="hidden" name="contest_id" id="contest_id" value="">
            </form>
        </div>
    </div>
    </div>

     <div class="modal fade" id="announceWinner" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
        aria-hidden="true">
        <div class="modal-dialog" role="document">
            <form method="post" class="form-validate form-announce" method="post">
                @csrf
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="exampleModalLabel">Announce Result</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        Are you sure you want apply result?
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                        <button type="button" class="btn btn-danger announceWinner">Yes</button>
                    </div>
                    <input type="hidden" name="ids" id="ids" value="">
                    <input type="hidden" name="contest_ids" id="contest_ids" value="">
                    <input type="hidden" name="result" id="result" value="">
            </form>
        </div>
    </div>
 </div>
 <div class="modal fade" id="playAds" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
        aria-hidden="true">
        <div class="modal-dialog" role="document">
            <form method="post" class="form-validate form-play" method="post">
                @csrf
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="exampleModalLabel">Announce Result</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        Are you sure you want play Ad now?
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                        <button type="button" class="btn btn-danger playAds">Yes</button>
                    </div>
                    <input type="hidden" name="play_id" id="play_id" value="">
                    <input type="hidden" name="play_contest_id" id="play_contest_id" value="">
            </form>
        </div>
    </div>
 </div>


@endsection

@section('footerJs')
    <script src="{{ asset('admin-assets/plugins/jqvalidation/jqBootstrapValidation-1.3.7.min.js') }}"></script>
    <script src="{{ asset('admin-assets/plugins/jqvalidation/jqBootstrapValidation-1.3.7.min.js') }}"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-validate/1.19.3/jquery.validate.js"></script>
    <script src="{{ asset('admin-assets/plugins/notification/toastr/toastr.min.js') }}"></script>
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
    <script>

        @if($endsin !=null && $contest->contest_status !=2)
        console.log(new Date('{{$endsin}}'));
        console.log(new Date());

    var countDownDate = new Date('{{$endsin}}').getTime();
    var x = setInterval(function() {
       
      // Get today's date and time
      var now = new Date().getTime();

      // Find the distance between now and the count down date
      var distance = countDownDate - now;
      console.log(distance);
      var seconds = Math.floor((distance % (1000 * 60)) / 1000);
      if(isNaN(seconds)) {

      } else {
        $('.actbn_btns').hide();
        document.getElementById("timingstarts").innerHTML = "Remaining "+seconds + " seconds ";
        $('#timingstarts').show();
      }
      console.log(new Date());
           if (distance < 0 ) {
                console.log('times up');
                document.getElementById("timingstarts").innerHTML = "";
                $('.actbn_btns').show();
                $('#timingstarts').hide();
          }
      }, 1000);

    @endif

        // Toaster options
        toastr.options = {
            "closeButton": false,
            "debug": false,
            "newestOnTop": false,
            "progressBar": false,
            "rtl": false,
            "positionClass": "toast-top-right",
            "preventDuplicates": false,
            "onclick": null,
            "showDuration": 300,
            "hideDuration": 1000,
            "timeOut": 1000,
            "extendedTimeOut": 1000,
            "showEasing": "swing",
            "hideEasing": "linear",
            "showMethod": "fadeIn",
            "hideMethod": "fadeOut"
        }

        $.ajaxSetup({
            headers: {
                'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
            }
        });

    function startRound(id,contest_id) {
            $("#id").val(id);
            $("#contest_id").val(contest_id);
            $("#deleteModal").modal("show");
        }
    function playAds(id,contest_id) {
            $("#play_id").val(id);
            $("#play_contest_id").val(contest_id);
            $("#playAds").modal("show");
        }
    function announceWinner(id,result,contest_id) {
            $("#ids").val(id);
            $("#result").val(result);
            $("#contest_ids").val(contest_id);
            $("#announceWinner").modal("show");
        }
    $(".deleteRecord").click(function() {
            $.ajax({
                type: 'POST',
                url: "{{ route('admin.contest.start_round') }}",
                data: $('.form-delete').serialize(),
                success: function(response) {
                    if (response.success) {
                        toastr["success"](response.message);
                        setTimeout(function() {
                            window.location.href = "{{ url('admin/contest/details') }}"+"/"+$("#contest_id").val();
                        }, 1000);
                    } else {
                        toastr["error"](response.message);
                    }
                },
                error: function() {
                    toastr["error"]("Something went wrong");
                }
            });
        });
    $(".playAds").click(function() {
        var ths = $(this);
            $.ajax({
                type: 'POST',
                url: "{{ route('admin.contest.play_ads') }}",
                data: $('.form-play').serialize(),
                success: function(response) {
                    if (response.success) {
                        toastr["success"](response.message);
                        setTimeout(function() {
                            $("#playAds").modal("hide");
                            $('.play'+$('#play_id').val()).hide();
                            location.reload();
                          //  window.location.href = "{{ url('admin/contest/details') }}"+"/"+$("#play_contest_id").val();
                        }, 1000);
                    } else {
                        toastr["error"](response.message);
                    }
                },
                error: function() {
                    toastr["error"]("Something went wrong");
                }
            });
        });

          $(".announceWinner").click(function() {
            $.ajax({
                type: 'POST',
                url: "{{ route('admin.contest.announce_result') }}",
                data: $('.form-announce').serialize(),
                success: function(response) {
                    if (response.success) {
                        toastr["success"](response.message);
                        setTimeout(function() {
                            window.location.href = "{{ url('admin/contest/details') }}"+"/"+$("#contest_ids").val();
                        }, 1000);
                    } else {
                        toastr["error"](response.message);
                    }
                },
                error: function() {
                    toastr["error"]("Something went wrong");
                }
            });
        });


          $(".announceFinalWinner").click(function() {
            $.ajax({
                type: 'POST',
                url: "{{ route('admin.contest.announce_final_winner') }}",
                data: {
                    'contest_id':'{{$contest->id}}',
                    '_token':'{{csrf_token()}}'
                },
                success: function(response) {
                    if (response.success) {
                        toastr["success"](response.message);
                        setTimeout(function() {
                            window.location.href = "{{ url('admin/contest/details') }}"+"/{{$contest->id}}";
                        }, 1000);
                    } else {
                        toastr["error"](response.message);
                    }
                },
                error: function() {
                    toastr["error"]("Something went wrong");
                }
            });
        });

          $('#completed_video_form').on('click',function(e){
                e.preventDefault();
               
                $.ajax({
                type: 'POST',
                url: "{{ route('admin.contest.saveCompleted') }}",
                data: {
                    'contest_id':'{{$contest->id}}',
                    'completed_video':$('#completed_video').val(),
                    '_token':'{{csrf_token()}}'
                },
                success: function(response) {
                    if (response.success) {
                        toastr["success"](response.message);
                        setTimeout(function() {
                            window.location.href = "{{ url('admin/contest/details') }}"+"/{{$contest->id}}";
                        }, 1000);
                    } else {
                        toastr["error"](response.message);
                    }
                },
                error: function() {
                    toastr["error"]("Something went wrong");
                }
            });
          });

          $('.dis_round').on('click',function(){
            //return false;
          })

    </script>
@endsection
