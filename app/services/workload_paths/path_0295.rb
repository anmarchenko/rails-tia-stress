# frozen_string_literal: true

module WorkloadPaths
  class Path0295
    INDEX = 295
    MODEL_OFFSETS = [129, 183, 126, 94, 112, 117, 139, 103, 154, 160].freeze
    SALT = 49029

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
