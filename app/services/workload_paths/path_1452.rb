# frozen_string_literal: true

module WorkloadPaths
  class Path1452
    INDEX = 1452
    MODEL_OFFSETS = [161, 97, 179, 44, 155, 73, 17, 35, 51, 158, 116].freeze
    SALT = 44331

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
