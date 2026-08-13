# frozen_string_literal: true

module WorkloadPaths
  class Path2838
    INDEX = 2838
    MODEL_OFFSETS = [92, 90, 60, 83, 139, 37, 47, 125].freeze
    SALT = 84656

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
