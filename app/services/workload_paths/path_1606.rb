# frozen_string_literal: true

module WorkloadPaths
  class Path1606
    INDEX = 1606
    MODEL_OFFSETS = [198, 184, 45, 101, 157, 178, 5, 98, 135, 99, 154, 106].freeze
    SALT = 98882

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
