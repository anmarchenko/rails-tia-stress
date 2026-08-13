# frozen_string_literal: true

module WorkloadPaths
  class Path6359
    INDEX = 6359
    MODEL_OFFSETS = [31, 10, 69, 17, 132, 188, 176, 158, 38, 18, 109].freeze
    SALT = 46411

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
