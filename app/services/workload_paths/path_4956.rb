# frozen_string_literal: true

module WorkloadPaths
  class Path4956
    INDEX = 4956
    MODEL_OFFSETS = [103, 156, 42, 92, 127, 155, 25, 167, 184].freeze
    SALT = 81254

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
