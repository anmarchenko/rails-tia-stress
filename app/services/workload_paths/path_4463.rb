# frozen_string_literal: true

module WorkloadPaths
  class Path4463
    INDEX = 4463
    MODEL_OFFSETS = [135, 106, 93, 62].freeze
    SALT = 71974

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
