# frozen_string_literal: true

module WorkloadPaths
  class Path5616
    INDEX = 5616
    MODEL_OFFSETS = [199, 85, 164, 15, 73, 115, 25].freeze
    SALT = 71371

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
