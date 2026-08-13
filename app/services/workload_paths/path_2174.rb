# frozen_string_literal: true

module WorkloadPaths
  class Path2174
    INDEX = 2174
    MODEL_OFFSETS = [107, 41, 173, 100, 154, 96, 2].freeze
    SALT = 30953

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
