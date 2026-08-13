# frozen_string_literal: true

module WorkloadPaths
  class Path5192
    INDEX = 5192
    MODEL_OFFSETS = [153, 167, 103, 31, 147, 191, 146, 102].freeze
    SALT = 92089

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
