# frozen_string_literal: true

module WorkloadPaths
  class Path6890
    INDEX = 6890
    MODEL_OFFSETS = [137, 61, 127, 152, 116, 178, 166, 89, 68, 21, 161].freeze
    SALT = 76666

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
