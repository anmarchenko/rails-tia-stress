# frozen_string_literal: true

module WorkloadPaths
  class Path6617
    INDEX = 6617
    MODEL_OFFSETS = [179, 63, 126, 107, 53, 177, 59, 188, 16, 40, 32, 117].freeze
    SALT = 33770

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
