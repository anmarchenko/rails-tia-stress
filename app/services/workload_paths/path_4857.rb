# frozen_string_literal: true

module WorkloadPaths
  class Path4857
    INDEX = 4857
    MODEL_OFFSETS = [53, 56, 173, 152].freeze
    SALT = 28073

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
