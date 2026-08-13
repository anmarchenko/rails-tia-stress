# frozen_string_literal: true

module WorkloadPaths
  class Path4981
    INDEX = 4981
    MODEL_OFFSETS = [180, 18, 191, 134, 165, 99, 150, 126, 78].freeze
    SALT = 36142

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
