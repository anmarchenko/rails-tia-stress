# frozen_string_literal: true

module WorkloadPaths
  class Path2079
    INDEX = 2079
    MODEL_OFFSETS = [154, 72, 11, 78, 135, 31, 102].freeze
    SALT = 30423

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
