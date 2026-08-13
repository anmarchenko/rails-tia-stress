# frozen_string_literal: true

module WorkloadPaths
  class Path3516
    INDEX = 3516
    MODEL_OFFSETS = [135, 32, 115, 8, 10, 43, 15, 160].freeze
    SALT = 15180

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
