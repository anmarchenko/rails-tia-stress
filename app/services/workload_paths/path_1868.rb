# frozen_string_literal: true

module WorkloadPaths
  class Path1868
    INDEX = 1868
    MODEL_OFFSETS = [8, 176, 67, 27, 75, 150, 167, 23, 97].freeze
    SALT = 37931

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
