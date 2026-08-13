# frozen_string_literal: true

module WorkloadPaths
  class Path1002
    INDEX = 1002
    MODEL_OFFSETS = [7, 46, 30, 55, 133, 1, 98, 22].freeze
    SALT = 19436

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
