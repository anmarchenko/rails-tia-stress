# frozen_string_literal: true

module WorkloadPaths
  class Path3104
    INDEX = 3104
    MODEL_OFFSETS = [150, 89, 103, 51, 65, 37, 134, 118, 142].freeze
    SALT = 57179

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
