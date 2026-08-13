# frozen_string_literal: true

module WorkloadPaths
  class Path3641
    INDEX = 3641
    MODEL_OFFSETS = [155, 62, 40, 157, 104, 128].freeze
    SALT = 37457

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
