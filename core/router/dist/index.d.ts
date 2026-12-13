type RouterFunction = (...args: any[]) => Promise<any>;
type FunctionWithEmit<T extends RouterFunction> = {
    emit: T;
    emitNet: T;
};
type NestedRouter = Record<string, FunctionWithEmit<RouterFunction>>;
type RouterFunctions = Record<string, FunctionWithEmit<RouterFunction> | NestedRouter>;
declare function eventProcedure<T extends RouterFunction>(event: string, callback: T): FunctionWithEmit<T>;
declare class RouterBuilder {
    create(): {
        router: <T extends RouterFunctions>(routes: T) => T;
        eventProcedure: typeof eventProcedure;
    };
}
declare const initRouter: RouterBuilder;
declare function createClient<T extends Record<string, FunctionWithEmit<(...args: any[]) => Promise<any>> | NestedRouter>>(): T;

export { createClient, initRouter };
