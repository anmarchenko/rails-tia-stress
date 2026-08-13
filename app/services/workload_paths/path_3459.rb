# frozen_string_literal: true

module WorkloadPaths
  class Path3459
    INDEX = 3459
    MODEL_OFFSETS = [58, 47, 31, 155, 152, 68].freeze
    SALT = 34976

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
