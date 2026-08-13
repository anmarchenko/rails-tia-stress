# frozen_string_literal: true

module WorkloadPaths
  class Path6271
    INDEX = 6271
    MODEL_OFFSETS = [89, 58, 143, 9, 100, 169, 10, 70, 182].freeze
    SALT = 84598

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
