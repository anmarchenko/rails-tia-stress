# frozen_string_literal: true

module WorkloadPaths
  class Path3795
    INDEX = 3795
    MODEL_OFFSETS = [194, 100, 189, 46, 146, 62, 85, 93, 191, 88, 22, 23].freeze
    SALT = 73373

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
