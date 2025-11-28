@extends('admin.layouts.master')

@section('headerFiles')
@section('content')
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/chartist/0.11.4/chartist.min.css" integrity="sha512-V0+DPzYyLzIiMiWCg3nNdY+NyIiK9bED/T1xNBj08CaIUyK3sXRpB26OUCIzujMevxY9TRJFHQIxTwgzb0jVLg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<div class="container">
    <div class="page-header">
        <div class="page-title">
            <h3>Dashboard</h3>
        </div>
    </div>

    <div class="row layout-spacing mb-4">

        <div class="col-xl-3 col-lg-3 col-md-3 col-sm-3 mb-4">
            <div class="widget-content-area  data-widgets bb-3-1">
                <div class="widget  t-1-widget">
                    <div class="media">
                        <div class="icon ml-2">
                            <i class="fas fa-users"></i>
                        </div>
                        <div class="media-body text-right">
                            <a href="{{ route('admin.customers') }}">
                                <p class="widget-text mb-0">Customers</p>
                                <p class="widget-numeric-value">{{ $customer_count }}</p>
                            </a>
                        </div>
                    </div>
                    <!-- <p class="widget-total-stats mt-2">0 New Customers</p> -->
                </div>
            </div>
        </div>

       

         <div class="col-xl-3 col-lg-3 col-md-3 col-sm-3 mb-4">
            <div class="widget-content-area  data-widgets bb-3-2">
                <div class="widget  t-2-widget">
                    <div class="media">
                        <div class="icon ml-2">
                            <i class="fas fa-users-cog"></i>
                        </div>
                        <div class="media-body text-right">
                            <a href="{{ route('admin.contest') }}">
                                <p class="widget-text mb-0">Total Contests</p>
                                <p class="widget-numeric-value" >{{ $total_contest_count }}</p>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
          <div class="col-xl-3 col-lg-3 col-md-3 col-sm-3 mb-4">
            <div class="widget-content-area  data-widgets bb-3-3">
                <div class="widget  t-3-widget">
                    <div class="media">
                        <div class="icon ml-2">
                            <i class="fas fa-users-class"></i>
                        </div>
                        <div class="media-body text-right">
                            <a href="{{ url('admin/contest?contest_status=3') }}">
                                <p class="widget-text mb-0">Upcoming Contests</p>
                                <p class="widget-numeric-value" >{{ $upcoming_contest_count }}</p>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
          <div class="col-xl-3 col-lg-3 col-md-3 col-sm-3 mb-4">
            <div class="widget-content-area  data-widgets bb-3-4">
                <div class="widget  t-4-widget">
                    <div class="media">
                        <div class="icon ml-2">
                            <i class="far fa-user-crown"></i>
                        </div>
                        <div class="media-body text-right">
                            <a href="{{ route('admin.report.winners') }}">
                                <p class="widget-text mb-0">Winners</p>
                                <p class="widget-numeric-value" >{{ $winner }}</p>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
       
    </div>
    
    
    <div class="row">
        <div class="col-lg-4">
           <div class="card">
               <h5 class="card-header text-black font-weight-bold">Statistics</h5>
               <div class="card-body">
                   <div class="chart">
                      <canvas id="myChart" style="height: 500px;"></canvas>
                    </div>
               </div>
           </div>
        </div>
        <div class="col-lg-8">
           <div class="card">
               <h5 class="card-header text-black font-weight-bold">Users </h5>
               <div class="card-body">
                   <div class="chart">
                      <canvas id="barChart" style="height: 500px;"></canvas>
                    </div>
               </div>
           </div>
        </div>
    </div>


</div>

@endsection

@section('footerJs')
 <script>
   

// const ctx = document.querySelector("#myChart");

// const labels = ["Customers","Contests",	"Winners"];

// const data = {
//   labels,
//   datasets: [
//     {
//       data: [120,, 90, 60],
//       label: "Favourite Colour",
//       backgroundColor: ["#f4f1de", "#e07a5f", "#f2cc8f"],
//       hoverOffset: 3
//     }
//   ]
// };

// const config = {
//   type: "pie",
//   data,
//   options: {
//     responsive: true,
//     maintainAspectRatio: false,

//     plugins: {
//       title: {
//         display: false,
//         text: "Favourite Colour",
//         position: "bottom"
//       },

//       tooltip: {
//         titleFont: { weight: "bold" }
//       },

//       legend: {
//         position: "bottom"
//       }
//     }
//   }
// };



var ctx = document.getElementById("myChart").getContext("2d");
var myPie = new Chart(ctx, {
  type: 'pie',
  data: {
    labels: ["Customers","Contests","Winners"],
    datasets: [{
      backgroundColor: ["#e21b20","#4a82bb","#28a745"],
      data: ['{{$customer_count}}', '{{$total_contest_count}}', '{{$winner}}']
    }],
  },
  options: {
    responsive: true,
    maintainAspectRatio: false,
    title: {
      display: false,
      fontStyle: 'bold',
      fontSize: 20
    },
    legend: {
        position: "bottom",
        display: false
    },
    tooltips: {
      callbacks: {
        label: function(tooltipItem, data) {
          var dataLabel = data.labels[tooltipItem.index];
          var value = ': ' + data.datasets[tooltipItem.datasetIndex].data[tooltipItem.index].toLocaleString();

          if (Chart.helpers.isArray(dataLabel)) {
            dataLabel = dataLabel.slice();
            dataLabel[0] += value;
          } else {
            dataLabel += value;
          }

          return dataLabel;
        }
      }
    }
  }
});


const lineChart = new Chart(ctx, config);
 </script>
 
 <script>

var ctxs = document.getElementById("barChart").getContext('2d');
var barChart = new Chart(ctxs, {
  type: 'bar',
  data: {
    labels: [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "June",
    "July",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec",
    
  ],
    datasets: [{
      label: 'Customers',
      data: ['{{$customers[1]}}', '{{$customers[2]}}', '{{$customers[3]}}', '{{$customers[4]}}','{{$customers[5]}}','{{$customers[6]}}','{{$customers[7]}}','{{$customers[8]}}','{{$customers[9]}}','{{$customers[10]}}','{{$customers[11]}}','{{$customers[12]}}'],
      backgroundColor: "rgb(74 131 187)"
    }, {
      label: 'Winners',
      data: ['{{$winners[1]}}', '{{$winners[2]}}', '{{$winners[3]}}', '{{$winners[4]}}','{{$winners[5]}}','{{$winners[6]}}','{{$winners[7]}}','{{$winners[8]}}','{{$winners[9]}}','{{$winners[10]}}','{{$winners[11]}}','{{$winners[12]}}'],
      backgroundColor: "rgb(226 27 32)"
    }]
  },
  options: {
    responsive: true,
    maintainAspectRatio: false,

    plugins: {
      title: {
        display: false,
        text: "Favourite Colour",
        position: "bottom"
      },

      tooltip: {
        titleFont: { weight: "bold" }
      },

      legend: {
        position: "top",
        display: true,
      }
    }
  }
});
 </script>
@endsection