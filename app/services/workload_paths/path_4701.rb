# frozen_string_literal: true

module WorkloadPaths
  class Path4701
    INDEX = 4701
    MODEL_OFFSETS = [178, 84, 118, 113, 59, 39, 140, 20, 100, 64, 6, 48].freeze
    SALT = 27644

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
