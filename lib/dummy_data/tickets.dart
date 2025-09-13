
import 'package:flutter/material.dart';

dynamic myTickets = [
  TicketItemModel(
    title: 'Airport Transfer Issue',
    ticketId: '#TK-2025-001',
    createdDate: 'Created 18 Feb, 2025',
    status: 'In Progress',
    statusColor: Color(0xFFFB923C),
    statusBackgroundColor: Color(0xFFFED7AA),
  ),
  TicketItemModel(
    title: 'Hotel Check-in Delay',
    ticketId: '#TK-2024-002',
    createdDate: 'Created 18 Feb, 2025',
    status: 'Resolved',
    statusColor: Colors.white,
    statusBackgroundColor: Color(0xFF7C2D92),
  ),
  TicketItemModel(
    title: 'App Login Issues',
    ticketId: '#TK-2024-001',
    createdDate: 'Created 18 Feb, 2025',
    status: 'Closed',
    statusColor: Colors.white,
    statusBackgroundColor: Color(0xFFDC2626),
  ),
  TicketItemModel(
    title: 'Flight Rescheduling Request',
    ticketId: '#TK-2025-003',
    createdDate: 'Created 20 Feb, 2025',
    status: 'Pending',
    statusColor: Color(0xFF1D4ED8),
    statusBackgroundColor: Color(0xFFDBEAFE),
  ),
  TicketItemModel(
    title: 'Lost Baggage Support',
    ticketId: '#TK-2025-004',
    createdDate: 'Created 21 Feb, 2025',
    status: 'In Progress',
    statusColor: Color(0xFFFB923C),
    statusBackgroundColor: Color(0xFFFED7AA),
  ),
  TicketItemModel(
    title: 'Hotel Booking Cancellation',
    ticketId: '#TK-2025-005',
    createdDate: 'Created 22 Feb, 2025',
    status: 'Resolved',
    statusColor: Colors.white,
    statusBackgroundColor: Color(0xFF15803D),
  ),
  TicketItemModel(
    title: 'Duplicate Payment Issue',
    ticketId: '#TK-2025-006',
    createdDate: 'Created 23 Feb, 2025',
    status: 'Closed',
    statusColor: Colors.white,
    statusBackgroundColor: Color(0xFFDC2626),
  ),
  TicketItemModel(
    title: 'Guided Tour Delay',
    ticketId: '#TK-2025-007',
    createdDate: 'Created 24 Feb, 2025',
    status: 'In Progress',
    statusColor: Color(0xFFFB923C),
    statusBackgroundColor: Color(0xFFFED7AA),
  ),
  TicketItemModel(
    title: 'Currency Exchange Query',
    ticketId: '#TK-2025-008',
    createdDate: 'Created 25 Feb, 2025',
    status: 'Pending',
    statusColor: Color(0xFF1D4ED8),
    statusBackgroundColor: Color(0xFFDBEAFE),
  ),
  TicketItemModel(
    title: 'Visa Processing Delay',
    ticketId: '#TK-2025-009',
    createdDate: 'Created 26 Feb, 2025',
    status: 'Resolved',
    statusColor: Colors.white,
    statusBackgroundColor: Color(0xFF7C2D92),
  ),
  TicketItemModel(
    title: 'Travel Insurance Claim',
    ticketId: '#TK-2025-010',
    createdDate: 'Created 27 Feb, 2025',
    status: 'Closed',
    statusColor: Colors.white,
    statusBackgroundColor: Color(0xFFDC2626),
  ),
  TicketItemModel(
    title: 'Change Room Request',
    ticketId: '#TK-2025-011',
    createdDate: 'Created 28 Feb, 2025',
    status: 'Resolved',
    statusColor: Colors.white,
    statusBackgroundColor: Color(0xFF15803D),
  ),
  TicketItemModel(
    title: 'Local Guide No Show',
    ticketId: '#TK-2025-012',
    createdDate: 'Created 01 Mar, 2025',
    status: 'In Progress',
    statusColor: Color(0xFFFB923C),
    statusBackgroundColor: Color(0xFFFED7AA),
  ),
  TicketItemModel(
    title: 'Cab Driver Overcharged',
    ticketId: '#TK-2025-013',
    createdDate: 'Created 02 Mar, 2025',
    status: 'Pending',
    statusColor: Color(0xFF1D4ED8),
    statusBackgroundColor: Color(0xFFDBEAFE),
  ),
];



class TicketItemModel {
  String? title;
  String? ticketId;
  String? createdDate;
  String? status;
  Color? statusColor;
  Color? statusBackgroundColor;

  TicketItemModel({
    this.title,
    this.ticketId,
    this.createdDate,
    this.status,
    this.statusColor,
    this.statusBackgroundColor,
  }) {
    title = title ?? '';
    ticketId = ticketId ?? '';
    createdDate = createdDate ?? '';
    status = status ?? '';
    statusColor = statusColor ?? Color(0xFFFB923C);
    statusBackgroundColor = statusBackgroundColor ?? Color(0xFFFED7AA);
  }
}
