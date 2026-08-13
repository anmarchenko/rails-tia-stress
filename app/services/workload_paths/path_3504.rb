# frozen_string_literal: true

module WorkloadPaths
  class Path3504
    INDEX = 3504
    MODEL_OFFSETS = [33, 103, 174, 7, 183, 5, 99, 65, 100].freeze
    SALT = 64566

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
