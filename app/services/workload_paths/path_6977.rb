# frozen_string_literal: true

module WorkloadPaths
  class Path6977
    INDEX = 6977
    MODEL_OFFSETS = [32, 115, 96, 42, 176, 159, 15, 142, 181, 98, 95].freeze
    SALT = 18806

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
