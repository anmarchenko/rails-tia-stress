# frozen_string_literal: true

module WorkloadPaths
  class Path4407
    INDEX = 4407
    MODEL_OFFSETS = [188, 76, 148, 120, 33, 34, 6, 122, 50, 195, 60, 174].freeze
    SALT = 92461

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
