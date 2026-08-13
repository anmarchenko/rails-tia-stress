# frozen_string_literal: true

module WorkloadPaths
  class Path5824
    INDEX = 5824
    MODEL_OFFSETS = [194, 167, 21, 23, 20, 179, 123, 39, 111, 146, 44, 198].freeze
    SALT = 25891

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
