# frozen_string_literal: true

module WorkloadPaths
  class Path2322
    INDEX = 2322
    MODEL_OFFSETS = [98, 71, 35, 147, 121, 162, 195, 197].freeze
    SALT = 19118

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
