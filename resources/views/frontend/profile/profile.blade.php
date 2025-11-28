<div class="col-12 col-md-8 col-lg-9">
    <form class="my-acc main-cont" method="POST" action="{{ route('update_profile') }}" enctype="multipart/form-data">
        @csrf
        <div class="cont">
            <h2 class="heading h2">My Profile</h2>

            <div class="form-sec pt-5">
                <div class="form-group">
                    <div class="col-md-6">
                        <input type="text" name="first_name" placeholder="Enter your First name"
                            value="{{ Auth::user()->first_name }}" required class="form-control"
                            placeholder="First Name">
                    </div>
                    <div class="col-md-6">
                        <input type="text" class="form-control" name="last_name" placeholder="Enter your Last name"
                            value="{{ Auth::user()->last_name }}" required>
                    </div>
                </div>
                <div class="form-group">
                    <div class="col-md-6">
                        <select class="form-select" required name="country_id" id="country_id"
                            aria-label="Default select example">
                            <option value="">Country</option>
                            @foreach ($countries as $row)
                                <option attr-data="" @if($row->country_id== Auth::user()->country_id) selected="" @endif value="{{ $row->country_id }}">{{ $row->country_name }}</option>
                            @endforeach
                        </select>
                    </div>
                    <div class="col-md-6">
                        <select class="form-select" name="city_id"  id="city_id" aria-label="Default select example">
                            <option value="">City</option>
                            @foreach ($cities as $row)
                                <option @if($row->id== Auth::user()->city_id) selected="" @endif value="{{ $row->id }}">{{ $row->city_name_en }}</option>
                            @endforeach
                        </select>
                    </div>
                </div>
                <div class="form-group">
                    <div class="col-md-6">
                        <div class="input-group">
                            <div class="input-group-prepend">
                                <select name="dial_code" id="dial_code" ng-model="user.Country_code" required=""
                                    class="form-select ng-pristine ng-untouched ng-empty ng-invalid ng-invalid-required"
                                    ng-class="{ 'is-invalid' : adduser.code.$invalid &amp;&amp; submitted }">
                                      @foreach ($countries as $row)
                                    <option  @if($row->country_dial_code== Auth::user()->dial_code) selected="" @endif  value="{{$row->country_dial_code}}">{{$row->country_dial_code}}</option>
                                     @endforeach
                                </select>
                            </div>
                            <input type="text" class="form-control" name="phone_number"
                                placeholder="Phone number" value="{{ Auth::user()->phone_number }}" required>
                        </div>


                    </div>

                    <div class="col-md-6">
                        <input type="text" name="email" placeholder="Enter your Email"
                            value="{{ Auth::user()->user_email }}" required class="form-control"
                            placeholder="Email">
                    </div>
                    
                  
                </div>
                <div class="form-group">
                    <div class="col-md-6">
                        <input class="form-control" name="image" accept=".jpg, .jpeg, .png" type="file" id="formFile"
                            placeholder="Passport upload">
                    </div>
                </div>




                <div class="form-group">
                    <div style="margin: 0 auto; padding-top:10px">
                        <button type="submit" class="connect-wallet mx-auto">Update</button>

                    </div>
                </div>
    </form>
</div>
<script>
     $('#country_id').change(function() {
            var html = [];
            var country_id = $(this).children("option:selected").val();
            var url = "{{ route('get_city') }}";
            if (country_id != '') {
                $.ajax({
                    type: "GET",
                    url: url,
                    data: {
                        country_id: country_id
                    },
                    dataType: "json",
                    success: function(responce) {
                        var html = '<option value="">Choose City...</option>';
                        if (responce.status == 1) {
                            var data = responce.data;
                            for (var i = 0; i < data.length; i++) {
                                html += '<option value="' + data[i]['id'] + '">' + data[i][
                                    'city_name_en'
                                ] + '</option>';
                            }
                        }
                        $('#city_id').html(html);
                         $('#city_id').niceSelect('destroy'); //destroy the plugin 
                        $('#city_id').niceSelect();
                    },
                    error: function(error) {
                        console.log(error);
                    }
                });
            }
        });
</script>
