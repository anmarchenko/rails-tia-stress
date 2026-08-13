# frozen_string_literal: true

module WorkloadPaths
  class Path2266
    INDEX = 2266
    MODEL_OFFSETS = [6, 55, 191, 65, 159, 26, 167, 91, 107, 35].freeze
    SALT = 95349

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
