<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" xmlns:v="urn:schemas-microsoft-com:vml"
    xmlns:o="urn:schemas-microsoft-com:office:office">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>{{config('global.site_name')}}</title>
</head>

<body style="margin: 0; color: #ffffff;">

    <div marginwidth="0" marginheight="0">
    <div marginwidth="0" marginheight="0" id="" dir="ltr" style="background-image: url('{{ asset('admin-assets/assets/img/lucky_spinner.jpg')}}'); background-size:cover; background-repeat: no-repeat; margin:0;padding:20px 0 20px 0;width:100%; margin: 0;">

    <table border="0" cellpadding="0" cellspacing="0" height="100%" width="100% ">
        <tbody>
            <tr>
                <td align="center" valign="top">
                    <table border="0" cellpadding="0" cellspacing="0" width="600" style="background:#eee;border-radius:10px!important; border: 1px solid #eee; overflow: hidden;">
                        <tbody>
                            <tr>
                                <td style="background: #eee;">
                                    <div style="padding: 15px 20px; background:#fff; padding-bottom: 15px;">
                                        <table style="background:#fff; font-family: Roboto,RobotoDraft,Helvetica,Arial,sans-serif;font-size:14px;width: 100%;">
                                            <tbody>
                                                <tr>
                                                    <td class="text-center">
                                                        <img src="{{ asset('') }}admin-assets/assets/img/lucky_spinner.png" alt="" style="max-width: 160px; margin-bottom: 0px; ">
                                                        <h2 style="color: #000; font-size: 30px;line-height: 100%;">{{$title}} </h2>
                                                    </td>

                                                </tr>
                                            </tbody>
                                        </table>
                                    </div>
                                </td>
                            </tr>
                        <tr>
                            <td align="center" valign="top" style="background: #fff;">
                                <table border="0" cellpadding="0" cellspacing="0" width="600" style="background: #000000;">
                                    <tbody>
                                        
                                        <!--<tr>-->
                                        <!--              <td align="center" style="padding:0;background: #000;">-->
                                                        
                                        <!--                  <img src="{{ asset('') }}frontend/images/winner_img.png" alt="Winner Banner" width="600" style="display:block; border:none; outline:none; text-decoration:none;">-->
                                                        
                                        <!--              </td>-->
                                        <!--              <h1 style="font-size: 28px; color: #222; margin: 0; font-weight: bold; text-align: center;">🎉 You Won the contest 🎉</h1>-->
                                        <!--            </tr>-->
                                    <tr>
                                        <td valign="top" style="background-color: #fff;border-top: 1px solid #eee;    background-image: linear-gradient(to bottom, #fff, #fff, #fff, #fff, #fff, #fff, #fff, #fff, #fff, #fff, #fff, #fff); padding:0;">
                                            <table border="0" cellpadding="20" cellspacing="0" width="100%" style="font-family: Roboto,RobotoDraft,Helvetica,Arial,sans-serif;">
                                                <tbody>
                                                <tr>
                                                    <td valign="top" style="padding-bottom: 0px;">

                                                        <div  style="color:#000;font-family: Roboto,RobotoDraft,Helvetica,Arial,sans-serif;font-size:14px;text-align:left;margin-top: 20px">
                                                            <h4 style="font-weight: 600; font-size: 18px; color: #000;">Dear {{$name}},</h4>
                                                            <p style="margin:0 0 30px; font-size: 14px; line-height: 26px; color: #000; text-align: left;">
                                                            {{$description}}
                                                            </p>



                                                        </div>
                                                    </td>
                                                </tr>
                                                </tbody>
                                            </table>
                                        </td>
                                    </tr>
                                    </tbody>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td style="background: #eee;">
                                <div style="padding: 20px; background: #fff; border-top: 1px solid #eee;">
                                    <table style="background: #fff; font-family: Roboto,RobotoDraft,Helvetica,Arial,sans-serif;font-size:14px;width: 100%;">
                                        <tbody>

                                            <tr>
                                                <td style="width: 100%;" colspan="2">
                                                    <table style="font-size: 14px; width: 100%;">
                                                        <tbody>


                                                            <tr>
                                                                <td colspan="2" valign="middle"
                                                                    style="padding:0;border:0;color:#aac482;font-family:Arial;font-size:12px;line-height:125%;text-align:center; background: #fff;">
                                                                    <p style="color: #000; padding-top: 20px; font-style: 14px; margin-top: 0px">
                                                                        © {{date('Y')}} {{ config('global.site_name') }}. All Rights Reserved.</p>
                                                                </td>
                                                            </tr>
                                                        </tbody>
                                                    </table>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </td>
            </tr>

        </tbody>
    </table>

</div>
</div>

</body>

</html>
