# frozen_string_literal: true

module WorkloadPaths
  class Path0989
    INDEX = 989
    MODEL_OFFSETS = [188, 84, 27, 162, 186, 174, 133, 76, 85, 62].freeze
    SALT = 66293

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
