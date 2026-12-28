function out = setupNumericalConditions(BC, varargin)
% SETUPNUMERICALCONDITIONS  Return anonymous function for evaluating BCs.
%
% We need this function so that we can construct a function handle that allows
% specifying boundary conditions with a vector. In the scalar case, we will be
% subtracting the nth entry of the BC vector from the (n-1)st derivative of the
% solution. In the system case, we will be subtracting the nth entry of the
% vector from the nth unknown function at the endpoint:

u = varargin{1};
% Check if we're dealing with scalar or system case:
if (length(u) == 1)
    % Scalar case, subtract entries of BC from U and its derivatives:
    u = u{1};
    % We must always have at least one condition
    out = u - BC(1);
    for bcCounter = 2:length(BC)
        % Add to the boundary conditions vector. It's tricky to initialize the
        % OUT argument to the correct dimensions, as we need to be able to
        % evaluate this both with CHEBFUNs, ADCHEBFUNs and TREEVARs, hence a
        % cheeky growth of the array.
        out = [out; diff(u, bcCounter-1) - BC(bcCounter)]; %#ok<AGROW>
    end
else
    assert(length(u) == length(BC), ...
        'CHEBFUN:CHEBOP:parseBC:numberOfConditions', ...
        ['The number of initial/final conditions appears to be greater than' ...
        ' the number of variables in problem. Specifying boundary ' ...
        'conditions as a vector for systems is only supported for first ' ...
        'order systems.']);
    % We must always have at least one condition
    out = u{1} - BC(1);
    for bcCounter = 2:length(BC)
        % Add to the boundary conditions vector. Like above, it's tricky to
        % initialize the OUT argument to the correct dimensions, as we need to
        % be able to evaluate this both with CHEBFUNs, ADCHEBFUNs and TREEVARs.
        % So, allow ourselves to grow the array, by subtracting elements from
        % the BC vector from the solution components.
        out = [out; u{bcCounter} - BC(bcCounter)]; %#ok<AGROW>
    end
end

end
