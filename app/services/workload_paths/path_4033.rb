# frozen_string_literal: true

module WorkloadPaths
  class Path4033
    INDEX = 4033
    MODEL_OFFSETS = [144, 163, 86, 64, 32, 185, 91].freeze
    SALT = 51498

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
