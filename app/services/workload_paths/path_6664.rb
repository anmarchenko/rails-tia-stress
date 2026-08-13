# frozen_string_literal: true

module WorkloadPaths
  class Path6664
    INDEX = 6664
    MODEL_OFFSETS = [83, 99, 169, 17, 176, 114, 18, 63, 5].freeze
    SALT = 94600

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
