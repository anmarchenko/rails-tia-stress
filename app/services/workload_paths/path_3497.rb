# frozen_string_literal: true

module WorkloadPaths
  class Path3497
    INDEX = 3497
    MODEL_OFFSETS = [173, 36, 162, 120, 76, 96, 13, 154].freeze
    SALT = 39857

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
