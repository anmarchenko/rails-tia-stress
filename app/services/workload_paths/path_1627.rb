# frozen_string_literal: true

module WorkloadPaths
  class Path1627
    INDEX = 1627
    MODEL_OFFSETS = [12, 26, 136, 27, 48, 100, 51, 4, 50, 155, 125, 64].freeze
    SALT = 40948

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
