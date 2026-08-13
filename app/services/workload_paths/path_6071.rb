# frozen_string_literal: true

module WorkloadPaths
  class Path6071
    INDEX = 6071
    MODEL_OFFSETS = [139, 70, 85, 196, 179, 154, 10].freeze
    SALT = 41847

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
