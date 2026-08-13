# frozen_string_literal: true

module WorkloadPaths
  class Path3744
    INDEX = 3744
    MODEL_OFFSETS = [21, 91, 71, 117, 126, 143].freeze
    SALT = 85655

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
