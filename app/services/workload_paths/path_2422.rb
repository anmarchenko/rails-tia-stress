# frozen_string_literal: true

module WorkloadPaths
  class Path2422
    INDEX = 2422
    MODEL_OFFSETS = [132, 21, 155, 112, 49, 102, 19, 79, 26, 31].freeze
    SALT = 44124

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
