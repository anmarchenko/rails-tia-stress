# frozen_string_literal: true

module WorkloadPaths
  class Path4350
    INDEX = 4350
    MODEL_OFFSETS = [59, 36, 114, 97, 140, 56, 149].freeze
    SALT = 72297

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
