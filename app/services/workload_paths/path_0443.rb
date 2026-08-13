# frozen_string_literal: true

module WorkloadPaths
  class Path0443
    INDEX = 443
    MODEL_OFFSETS = [42, 159, 31, 156, 24, 152, 199, 99, 88, 133, 32].freeze
    SALT = 29257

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
