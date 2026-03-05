import { Component, OnInit } from '@angular/core';
import { UserService, User } from './user.service';
import { OrderService, Order } from './order.service';

@Component({
  selector: 'app-root',
  templateUrl: './app.component.html',
  styleUrls: ['./app.component.css']
})
export class AppComponent implements OnInit {
  users: User[] = [];
  orders: Order[] = [];
  newUser: User = { name: '', email: '' };
  newOrder: Order = { userId: 0, product: '', amount: 0 };

  constructor(
    private userService: UserService,
    private orderService: OrderService
  ) {}

  ngOnInit() {
    this.loadUsers();
    this.loadOrders();
  }

  loadUsers() {
    this.userService.getUsers().subscribe(data => this.users = data);
  }

  loadOrders() {
    this.orderService.getOrders().subscribe(data => this.orders = data);
  }

  addUser() {
    this.userService.createUser(this.newUser).subscribe(() => {
      this.loadUsers();
      this.newUser = { name: '', email: '' };
    });
  }

  deleteUser(id: number) {
    this.userService.deleteUser(id).subscribe(() => this.loadUsers());
  }

  addOrder() {
    this.orderService.createOrder(this.newOrder).subscribe(() => {
      this.loadOrders();
      this.newOrder = { userId: 0, product: '', amount: 0 };
    });
  }

  deleteOrder(id: number) {
    this.orderService.deleteOrder(id).subscribe(() => this.loadOrders());
  }
}
