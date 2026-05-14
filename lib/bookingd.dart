import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class BookingDetailsPage extends StatefulWidget {
  final String facilityName;

  BookingDetailsPage({required this.facilityName});

  @override
  _BookingDetailsPageState createState() => _BookingDetailsPageState();
}

class _BookingDetailsPageState extends State<BookingDetailsPage> {
  DateTime _selectedDate = DateTime.now(); // Default selected date
  TimeOfDay _selectedTime = TimeOfDay.now(); // Default selected time

  // Function to show time picker
  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  // Function to show a confirmation dialog
  Future<void> _showConfirmationDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // User must tap a button to close the dialog
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Confirm Booking'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Facility: ${widget.facilityName}'),
                Text(
                    'Date: ${_selectedDate.toLocal().toString().split(' ')[0]}'),
                Text('Time: ${_selectedTime.format(context)}'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text('Confirm'),
              onPressed: () {
                Navigator.of(context).pop();
                // Show booking confirmation snack bar
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        "Booked ${widget.facilityName} on ${_selectedDate.toLocal()} at ${_selectedTime.format(context)}"),
                    backgroundColor: Color.fromARGB(255, 150, 47, 47),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Booking Details",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Color.fromARGB(255, 150, 47, 47),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Facility: ${widget.facilityName}",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            // Calendar for booking date selection
            TableCalendar(
              focusedDay: _selectedDate,
              firstDay: DateTime.now(),
              lastDay: DateTime.now().add(Duration(days: 365)),
              calendarFormat: CalendarFormat.month,
              selectedDayPredicate: (day) {
                return isSameDay(_selectedDate, day);
              },
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDate = selectedDay;
                });
              },
            ),

            SizedBox(height: 20),

            Text(
              "Selected Date: ${_selectedDate.toLocal()}".split(' ')[0],
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            // Button to select time
            ElevatedButton(
              onPressed: () => _selectTime(context),
              child: Text('Select Time'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 150, 47, 47),
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),

            SizedBox(height: 20),

            // Display selected time
            Text(
              "Selected Time: ${_selectedTime.format(context)}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 40), // Moves the button up

            // Confirm Booking Button
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 150, 47, 47),
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: _showConfirmationDialog,
                child: Text(
                  "Confirm Booking",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
