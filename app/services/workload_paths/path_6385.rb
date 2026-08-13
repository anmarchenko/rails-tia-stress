# frozen_string_literal: true

module WorkloadPaths
  class Path6385
    INDEX = 6385
    MODEL_OFFSETS = [55, 136, 113, 65, 2, 162, 71, 58, 184, 84].freeze
    SALT = 21249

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
