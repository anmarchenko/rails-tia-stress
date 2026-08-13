# frozen_string_literal: true

module WorkloadPaths
  class Path6845
    INDEX = 6845
    MODEL_OFFSETS = [38, 104, 44, 27, 101, 46, 169, 31].freeze
    SALT = 53919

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
