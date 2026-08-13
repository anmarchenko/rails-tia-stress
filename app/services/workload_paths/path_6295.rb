# frozen_string_literal: true

module WorkloadPaths
  class Path6295
    INDEX = 6295
    MODEL_OFFSETS = [131, 190, 109, 74, 5, 94, 177, 148, 25, 12].freeze
    SALT = 71495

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
