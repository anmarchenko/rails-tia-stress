# frozen_string_literal: true

module WorkloadPaths
  class Path2009
    INDEX = 2009
    MODEL_OFFSETS = [97, 195, 163, 12, 173, 184, 8, 90, 170, 35, 103, 140].freeze
    SALT = 97013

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
