# frozen_string_literal: true

module WorkloadPaths
  class Path1740
    INDEX = 1740
    MODEL_OFFSETS = [85, 26, 15, 37, 66, 139, 132].freeze
    SALT = 51713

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
