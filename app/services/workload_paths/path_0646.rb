# frozen_string_literal: true

module WorkloadPaths
  class Path0646
    INDEX = 646
    MODEL_OFFSETS = [159, 136, 152, 12, 180, 45, 15, 196].freeze
    SALT = 18977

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
