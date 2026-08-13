# frozen_string_literal: true

module WorkloadPaths
  class Path2070
    INDEX = 2070
    MODEL_OFFSETS = [23, 69, 48, 91, 37, 164, 3].freeze
    SALT = 25459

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
