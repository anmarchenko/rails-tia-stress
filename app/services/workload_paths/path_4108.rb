# frozen_string_literal: true

module WorkloadPaths
  class Path4108
    INDEX = 4108
    MODEL_OFFSETS = [107, 26, 158, 172, 117, 150, 143, 20, 77].freeze
    SALT = 35184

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
