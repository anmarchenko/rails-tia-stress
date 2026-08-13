# frozen_string_literal: true

module WorkloadPaths
  class Path4994
    INDEX = 4994
    MODEL_OFFSETS = [136, 143, 134, 193].freeze
    SALT = 52178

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
